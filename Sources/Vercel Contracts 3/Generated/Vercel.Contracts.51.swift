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
public import Vercel_Types_4

extension VercelContracts3.V1.Integrations.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Products: Products.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: VercelContracts3.V1.Integrations.Configuration.Products.Request.ListQuery
            ) async throws(Vercel.Failure) -> VercelContracts3.V1.Integrations.Configuration.Products.Reply.List
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products: HTTP.Interface {}

extension VercelContracts3.V1.Integrations.Configuration.Products.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/integrations/configuration"
        \.id
        "products"
        HTTP.Query.form(VercelContracts3.V1.Integrations.Configuration.Products.Request.ListQuery.self)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products {
    public enum Request {}
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Request {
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

extension VercelContracts3.V1.Integrations.Configuration.Products {
    public enum Reply {}
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var configuration: Vercel.Project3
        public var integration: Vercel.Group
        public var products: [VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products]

        public init(configuration: Vercel.Project3, integration: Vercel.Group, products: [VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products]) {
            self.configuration = configuration
            self.integration = integration
            self.products = products
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.PrimaryProtocol {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication.Status {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation.Status {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Status {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Format {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case ndjson
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Status {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Status {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "proto": .proto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .proto: "proto"
        case .other(let value): value
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case proto
        case other(String)
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication.Status
        @Named("appUrlRegistrationSupport")
        public var appUrlRegistrationSupport: Bool?

        public init(status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication.Status, appUrlRegistrationSupport: Bool? = nil) {
            self.status = status
            self.appUrlRegistrationSupport = appUrlRegistrationSupport
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Experimentation: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation.Status
        @Named("edgeConfigSyncingSupport")
        public var edgeConfigSyncingSupport: Bool?

        public init(status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation.Status, edgeConfigSyncingSupport: Bool? = nil) {
            self.status = status
            self.edgeConfigSyncingSupport = edgeConfigSyncingSupport
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogDrain: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Status
        public var endpoint: String
        public var format: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Format
        public var headers: [String: String]?

        public init(
            status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Status,
            endpoint: String,
            format: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain.Format,
            headers: [String: String]? = nil
        ) {
            self.status = status
            self.endpoint = endpoint
            self.format = format
            self.headers = headers
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Storage: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Status
        public var repl: Vercel.Repl?

        public init(status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage.Status, repl: Vercel.Repl? = nil) {
            self.status = status
            self.repl = repl
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceDrain: Hashable, Sendable, JSON.Coded {
        public var status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Status
        public var endpoint: String
        public var format: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Format
        public var headers: [String: String]?

        public init(
            status: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Status,
            endpoint: String,
            format: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain.Format,
            headers: [String: String]? = nil
        ) {
            self.status = status
            self.endpoint = endpoint
            self.format = format
            self.headers = headers
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products {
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

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Protocols: Hashable, Sendable, JSON.Coded {
        public var ai: Vercel.Ai?
        public var authentication: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication?
        public var checks: Vercel.Ai?
        public var experimentation: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation?
        @Named("logDrain")
        public var logDrain: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain?
        public var messaging: Vercel.Ai?
        public var observability: Vercel.Ai?
        public var other: Vercel.Ai?
        public var storage: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage?
        @Named("traceDrain")
        public var traceDrain: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain?
        public var video: Vercel.Ai?
        public var workflow: Vercel.Ai?

        public init(
            ai: Vercel.Ai? = nil,
            authentication: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Authentication? = nil,
            checks: Vercel.Ai? = nil,
            experimentation: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Experimentation? = nil,
            logDrain: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.LogDrain? = nil,
            messaging: Vercel.Ai? = nil,
            observability: Vercel.Ai? = nil,
            other: Vercel.Ai? = nil,
            storage: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.Storage? = nil,
            traceDrain: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols.TraceDrain? = nil,
            video: Vercel.Ai? = nil,
            workflow: Vercel.Ai? = nil
        ) {
            self.ai = ai
            self.authentication = authentication
            self.checks = checks
            self.experimentation = experimentation
            self.logDrain = logDrain
            self.messaging = messaging
            self.observability = observability
            self.other = other
            self.storage = storage
            self.traceDrain = traceDrain
            self.video = video
            self.workflow = workflow
        }
    }
}

extension VercelContracts3.V1.Integrations.Configuration.Products.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Products: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("metadataSchema")
        public var metadataSchema: Vercel.MetadataSchema
        public var name: String
        public var protocols: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols
        public var slug: String
        @Named("primaryProtocol")
        public var primaryProtocol: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.PrimaryProtocol?

        public init(
            id: String,
            metadataSchema: Vercel.MetadataSchema,
            name: String,
            protocols: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.Protocols,
            slug: String,
            primaryProtocol: VercelContracts3.V1.Integrations.Configuration.Products.Reply.List.Products.PrimaryProtocol? = nil
        ) {
            self.id = id
            self.metadataSchema = metadataSchema
            self.name = name
            self.protocols = protocols
            self.slug = slug
            self.primaryProtocol = primaryProtocol
        }
    }
}
