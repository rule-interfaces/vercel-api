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
public import Vercel_Types_3

extension VercelContracts5.V2.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogDrains: LogDrains.Interface, Sendable {
        public protocol Interface {
            func list(_ query: VercelContracts5.V2.Integrations.LogDrains.Request.ListQuery) async throws(Vercel.Failure) -> [Vercel.GetIntegrationLogDrainsReply]
            func create(
                _ query: VercelContracts5.V2.Integrations.LogDrains.Request.CreateQuery,
                _ request: VercelContracts5.V2.Integrations.LogDrains.Request.Create
            ) async throws(Vercel.Failure) -> Vercel.GetIntegrationLogDrainsReply
        }
    }
}

extension VercelContracts5.V2.Integrations.LogDrains: HTTP.Interface {}

extension VercelContracts5.V2.Integrations.LogDrains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/integrations/log-drains"
        HTTP.Query.form(VercelContracts5.V2.Integrations.LogDrains.Request.ListQuery.self)
    }
}

extension VercelContracts5.V2.Integrations.LogDrains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/integrations/log-drains"
        HTTP.Query.form(VercelContracts5.V2.Integrations.LogDrains.Request.CreateQuery.self)
        HTTP.Body.json(VercelContracts5.V2.Integrations.LogDrains.Request.Create.self)
    }
}

extension VercelContracts5.V2.Integrations.LogDrains {
    public enum Request {}
}

extension VercelContracts5.V2.Integrations.LogDrains.Request {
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

extension VercelContracts5.V2.Integrations.LogDrains.Request {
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

extension VercelContracts5.V2.Integrations.LogDrains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("projectIds")
        public var projectIds: [String]?
        public var secret: String?
        @Named("deliveryFormat")
        public var deliveryFormat: VercelContracts5.V2.Integrations.LogDrains.Request.Create.DeliveryFormat?
        public var sources: [VercelContracts5.V2.Integrations.LogDrains.Request.Create.Sources]?
        public var headers: [String: String]?
        public var environments: [VercelContracts5.V2.Integrations.LogDrains.Request.Create.Environments]?

        public init(
            name: String,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            projectIds: [String]? = nil,
            secret: String? = nil,
            deliveryFormat: VercelContracts5.V2.Integrations.LogDrains.Request.Create.DeliveryFormat? = nil,
            sources: [VercelContracts5.V2.Integrations.LogDrains.Request.Create.Sources]? = nil,
            headers: [String: String]? = nil,
            environments: [VercelContracts5.V2.Integrations.LogDrains.Request.Create.Environments]? = nil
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

extension VercelContracts5.V2.Integrations.LogDrains.Request.Create.DeliveryFormat {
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

extension VercelContracts5.V2.Integrations.LogDrains.Request.Create.Sources {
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

extension VercelContracts5.V2.Integrations.LogDrains.Request.Create.Environments {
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

extension VercelContracts5.V2.Integrations.LogDrains.Request.Create {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts5.V2.Integrations.LogDrains.Request.Create {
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

extension VercelContracts5.V2.Integrations.LogDrains.Request.Create {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}
