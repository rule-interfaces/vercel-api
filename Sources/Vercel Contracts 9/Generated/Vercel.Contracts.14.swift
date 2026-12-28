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

extension VercelContracts9.V2.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogDrains: LogDrains.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts9.V2.Integrations.LogDrains.Request.ListQuery) async throws(Vercel.Failure) -> [VercelContracts9.V2.Integrations.LogDrains.Reply.List]
            func create(
                _ query: VercelContracts9.V2.Integrations.LogDrains.Request.CreateQuery,
                _ request: VercelContracts9.V2.Integrations.LogDrains.Request.Create
            ) async throws(Vercel.Failure) -> VercelContracts9.V2.Integrations.LogDrains.Reply.Create
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains: HTTP.Interface {}

extension VercelContracts9.V2.Integrations.LogDrains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/integrations/log-drains"
        HTTP.Query.form(VercelContracts9.V2.Integrations.LogDrains.Request.ListQuery.self)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/integrations/log-drains"
        HTTP.Query.form(VercelContracts9.V2.Integrations.LogDrains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts9.V2.Integrations.LogDrains.Request.Create.self)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains {
    public enum Request {}
}

extension VercelContracts9.V2.Integrations.LogDrains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension VercelContracts9.V2.Integrations.LogDrains.Request {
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

extension VercelContracts9.V2.Integrations.LogDrains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("projectIds")
        public var projectIds: [String]?
        public var secret: String?
        @Named("deliveryFormat")
        public var deliveryFormat: VercelContracts9.V2.Integrations.LogDrains.Request.Create.DeliveryFormat?
        public var sources: [VercelContracts9.V2.Integrations.LogDrains.Request.Create.Sources]?
        public var headers: [String: String]?
        public var environments: [VercelContracts9.V2.Integrations.LogDrains.Request.Create.Environments]?

        public init(
            name: String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            projectIds: [String]? = nil,
            secret: String? = nil,
            deliveryFormat: VercelContracts9.V2.Integrations.LogDrains.Request.Create.DeliveryFormat? = nil,
            sources: [VercelContracts9.V2.Integrations.LogDrains.Request.Create.Sources]? = nil,
            headers: [String: String]? = nil,
            environments: [VercelContracts9.V2.Integrations.LogDrains.Request.Create.Environments]? = nil
        ) {
            self.name = name
            self.url = url
            self.projectIds = projectIds
            self.secret = secret
            self.deliveryFormat = deliveryFormat
            self.sources = sources
            self.headers = headers
            self.environments = environments
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains {
    public enum Reply {}
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var source: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source
        public var url: String
        public var branch: String?
        @Named("clientId")
        public var clientId: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("createdFrom")
        public var createdFrom: VercelContracts9.V2.Integrations.LogDrains.Reply.List.CreatedFrom?
        @Named("deliveryFormat")
        public var deliveryFormat: VercelContracts9.V2.Integrations.LogDrains.Reply.List.DeliveryFormat?
        public var environments: [VercelContracts9.V2.Integrations.LogDrains.Reply.List.Environments]?
        public var headers: [String: String]?
        @Named("projectId")
        public var projectId: String?
        @Named("projectIds")
        public var projectIds: [String]?
        @Named("samplingRate")
        public var samplingRate: Double?
        public var sources: [VercelContracts9.V2.Integrations.LogDrains.Reply.List.Sources]?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            ownerId: String,
            source: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source,
            url: String,
            branch: String? = nil,
            clientId: String? = nil,
            configurationId: String? = nil,
            createdFrom: VercelContracts9.V2.Integrations.LogDrains.Reply.List.CreatedFrom? = nil,
            deliveryFormat: VercelContracts9.V2.Integrations.LogDrains.Reply.List.DeliveryFormat? = nil,
            environments: [VercelContracts9.V2.Integrations.LogDrains.Reply.List.Environments]? = nil,
            headers: [String: String]? = nil,
            projectId: String? = nil,
            projectIds: [String]? = nil,
            samplingRate: Double? = nil,
            sources: [VercelContracts9.V2.Integrations.LogDrains.Reply.List.Sources]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.source = source
            self.url = url
            self.branch = branch
            self.clientId = clientId
            self.configurationId = configurationId
            self.createdFrom = createdFrom
            self.deliveryFormat = deliveryFormat
            self.environments = environments
            self.headers = headers
            self.projectId = projectId
            self.projectIds = projectIds
            self.samplingRate = samplingRate
            self.sources = sources
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var source: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source
        public var url: String
        public var branch: String?
        @Named("clientId")
        public var clientId: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("createdFrom")
        public var createdFrom: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.CreatedFrom?
        @Named("deliveryFormat")
        public var deliveryFormat: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.DeliveryFormat?
        public var environments: [VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Environments]?
        public var headers: [String: String]?
        @Named("projectId")
        public var projectId: String?
        @Named("projectIds")
        public var projectIds: [String]?
        @Named("samplingRate")
        public var samplingRate: Double?
        public var sources: [VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Sources]?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            ownerId: String,
            source: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source,
            url: String,
            branch: String? = nil,
            clientId: String? = nil,
            configurationId: String? = nil,
            createdFrom: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.CreatedFrom? = nil,
            deliveryFormat: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.DeliveryFormat? = nil,
            environments: [VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Environments]? = nil,
            headers: [String: String]? = nil,
            projectId: String? = nil,
            projectIds: [String]? = nil,
            samplingRate: Double? = nil,
            sources: [VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Sources]? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.ownerId = ownerId
            self.source = source
            self.url = url
            self.branch = branch
            self.clientId = clientId
            self.configurationId = configurationId
            self.createdFrom = createdFrom
            self.deliveryFormat = deliveryFormat
            self.environments = environments
            self.headers = headers
            self.projectId = projectId
            self.projectIds = projectIds
            self.samplingRate = samplingRate
            self.sources = sources
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.CreatedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "integration": .integration
            case "self-served": .selfServed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .integration: "integration"
        case .selfServed: "self-served"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.DeliveryFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            case "protobuf": .protobuf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .protobuf: "protobuf"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Environments {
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

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("self-served") { return .selfServed(try VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(
            kind: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.Kind,
            defaultFor: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed.DefaultFor?
        ) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.Integration.Kind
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
            kind: VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.Integration.Kind,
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

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List {
    public enum CreatedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integration
        case selfServed
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case protobuf
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.SelfServed)
        indirect case integration(VercelContracts9.V2.Integrations.LogDrains.Reply.List.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.List {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Request.Create.DeliveryFormat {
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

extension VercelContracts9.V2.Integrations.LogDrains.Request.Create.Sources {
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

extension VercelContracts9.V2.Integrations.LogDrains.Request.Create.Environments {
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

extension VercelContracts9.V2.Integrations.LogDrains.Request.Create {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Request.Create {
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

extension VercelContracts9.V2.Integrations.LogDrains.Request.Create {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.CreatedFrom {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "integration": .integration
            case "self-served": .selfServed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .integration: "integration"
        case .selfServed: "self-served"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.DeliveryFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "ndjson": .ndjson
            case "protobuf": .protobuf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .ndjson: "ndjson"
        case .protobuf: "protobuf"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Environments {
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

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.DefaultFor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eve-tracing": .eveTracing
            case "nextjs-tracing": .nextjsTracing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eveTracing: "eve-tracing"
        case .nextjsTracing: "nextjs-tracing"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed {
    public enum DefaultFor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eveTracing
        case nextjsTracing
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case selfServed = "self-served"
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.Integration.Kind {
    public var description: String { rawValue }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.Integration {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integration
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("integration") {
                    return .integration(try VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.Integration.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("self-served") {
                    return .selfServed(try VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .selfServed(let value): try VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.coder.json(value)
                case .integration(let value): try VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.Integration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServed: Hashable, Sendable, JSON.Coded {
        public let kind: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.Kind
        @Named("defaultFor")
        public var defaultFor: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.DefaultFor?

        public init(defaultFor: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.DefaultFor? = nil) {
            self.defaultFor = defaultFor
            self.kind = .selfServed
        }

        private init(
            kind: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.Kind,
            defaultFor: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed.DefaultFor?
        ) {
            self.kind = kind
            self.defaultFor = defaultFor
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Integration: Hashable, Sendable, JSON.Coded {
        @Named("integrationConfigurationId")
        public var integrationConfigurationId: String
        @Named("integrationId")
        public var integrationId: String
        public let kind: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.Integration.Kind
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
            kind: VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.Integration.Kind,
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

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Sources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "build": .build
            case "edge": .edge
            case "external": .external
            case "firewall": .firewall
            case "lambda": .lambda
            case "redirect": .redirect
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .build: "build"
        case .edge: "edge"
        case .external: "external"
        case .firewall: "firewall"
        case .lambda: "lambda"
        case .redirect: "redirect"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create {
    public enum CreatedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integration
        case selfServed
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case protobuf
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case selfServed(VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.SelfServed)
        indirect case integration(VercelContracts9.V2.Integrations.LogDrains.Reply.Create.Source.Integration)
        case other(JSON)
    }
}

extension VercelContracts9.V2.Integrations.LogDrains.Reply.Create {
    public enum Sources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case build
        case edge
        case external
        case firewall
        case lambda
        case redirect
        case `static`
        case other(String)
    }
}
