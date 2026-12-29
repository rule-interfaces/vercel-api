import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIntegrationLogDrainsReply: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Double
        public var id: String
        public var name: String
        @Named("ownerId")
        public var ownerId: String
        public var source: Vercel.Source2
        public var url: String
        public var branch: String?
        @Named("clientId")
        public var clientId: String?
        @Named("configurationId")
        public var configurationId: String?
        @Named("createdFrom")
        public var createdFrom: Vercel.GetIntegrationLogDrainsReply.CreatedFrom?
        @Named("deliveryFormat")
        public var deliveryFormat: Vercel.GetIntegrationLogDrainsReply.DeliveryFormat?
        public var environments: [Vercel.GetIntegrationLogDrainsReply.Environments]?
        public var headers: [String: String]?
        @Named("projectId")
        public var projectId: String?
        @Named("projectIds")
        public var projectIds: [String]?
        @Named("samplingRate")
        public var samplingRate: Double?
        public var sources: [Vercel.GetIntegrationLogDrainsReply.Sources]?

        public init(
            createdAt: Double,
            id: String,
            name: String,
            ownerId: String,
            source: Vercel.Source2,
            url: String,
            branch: String? = nil,
            clientId: String? = nil,
            configurationId: String? = nil,
            createdFrom: Vercel.GetIntegrationLogDrainsReply.CreatedFrom? = nil,
            deliveryFormat: Vercel.GetIntegrationLogDrainsReply.DeliveryFormat? = nil,
            environments: [Vercel.GetIntegrationLogDrainsReply.Environments]? = nil,
            headers: [String: String]? = nil,
            projectId: String? = nil,
            projectIds: [String]? = nil,
            samplingRate: Double? = nil,
            sources: [Vercel.GetIntegrationLogDrainsReply.Sources]? = nil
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

extension Vercel.GetIntegrationLogDrainsReply.CreatedFrom {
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

extension Vercel.GetIntegrationLogDrainsReply.DeliveryFormat {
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

extension Vercel.GetIntegrationLogDrainsReply.Environments {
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

extension Vercel.GetIntegrationLogDrainsReply.Sources {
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

extension Vercel.GetIntegrationLogDrainsReply {
    public enum CreatedFrom: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case integration
        case selfServed
        case other(String)
    }
}

extension Vercel.GetIntegrationLogDrainsReply {
    public enum DeliveryFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case protobuf
        case other(String)
    }
}

extension Vercel.GetIntegrationLogDrainsReply {
    public enum Environments: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preview
        case production
        case other(String)
    }
}

extension Vercel.GetIntegrationLogDrainsReply {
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
