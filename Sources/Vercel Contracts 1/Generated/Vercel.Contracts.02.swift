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

extension VercelContracts1.V1.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Daemons: Daemons.Interface, Sendable {
        public protocol Interface {
            var instances: VercelContracts1.V1.Projects.Daemons.Instances { get }
            func list(idOrName: String, _ query: VercelContracts1.V1.Projects.Daemons.Request.ListQuery) async throws(Vercel.Failure) -> VercelContracts1.V1.Projects.Daemons.Reply.List
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons: HTTP.Interface {}

extension VercelContracts1.V1.Projects.Daemons.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.idOrName
        "daemons"
        HTTP.Query.form(VercelContracts1.V1.Projects.Daemons.Request.ListQuery.self)
    }
}

extension VercelContracts1.V1.Projects.Daemons {
    public enum Request {}
}

extension VercelContracts1.V1.Projects.Daemons.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: String?
        public var cursor: String?
        @Named("scopeType")
        public var scopeType: VercelContracts1.V1.Projects.Daemons.Request.ListQuery.ScopeType?
        @Named("scopeValue")
        public var scopeValue: String?
        @Named("teamId")
        public var teamId: String?
        public var slug: String?

        public init(
            limit: String? = nil,
            cursor: String? = nil,
            scopeType: VercelContracts1.V1.Projects.Daemons.Request.ListQuery.ScopeType? = nil,
            scopeValue: String? = nil,
            teamId: String? = nil,
            slug: String? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.scopeType = scopeType
            self.scopeValue = scopeValue
            self.teamId = teamId
            self.slug = slug
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons {
    public enum Reply {}
}

extension VercelContracts1.V1.Projects.Daemons.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var daemons: [VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons]
        public var pagination: VercelContracts1.V1.Projects.Daemons.Reply.List.Pagination

        public init(daemons: [VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons], pagination: VercelContracts1.V1.Projects.Daemons.Reply.List.Pagination) {
            self.daemons = daemons
            self.pagination = pagination
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Request.ListQuery.ScopeType {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Daemons.Request.ListQuery {
    public enum ScopeType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case target
        case branch
        case customEnvironment
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amd64": .amd64
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amd64: "amd64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.ConfiguredInstances {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try JSON.Dictionary(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Instances {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .object(let value): try JSON.Dictionary(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet.Scheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP": .http
            case "HTTPS": .https
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "HTTP"
        case .https: "HTTPS"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpHeaders: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpGet: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var port: Double
        public var scheme: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet.Scheme
        public var host: String?
        @Named("httpHeaders")
        public var httpHeaders: [VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet.HttpHeaders]?

        public init(
            path: String,
            port: Double,
            scheme: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet.Scheme,
            host: String? = nil,
            httpHeaders: [VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet.HttpHeaders]? = nil
        ) {
            self.path = path
            self.port = port
            self.scheme = scheme
            self.host = host
            self.httpHeaders = httpHeaders
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var memory: String

        public init(memory: String) {
            self.memory = memory
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config {
    public enum ConfiguredInstances: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case object([String: Double])
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var requested: String
        public var resolved: String

        public init(requested: String, resolved: String) {
            self.requested = requested
            self.resolved = resolved
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config {
    public enum Instances: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case object([String: Double])
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LivenessProbe: Hashable, Sendable, JSON.Coded {
        @Named("httpGet")
        public var httpGet: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet
        @Named("failureThreshold")
        public var failureThreshold: Double?
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("periodSeconds")
        public var periodSeconds: Double?
        @Named("successThreshold")
        public var successThreshold: Double?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Double?

        public init(
            httpGet: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe.HttpGet,
            failureThreshold: Double? = nil,
            initialDelaySeconds: Double? = nil,
            periodSeconds: Double? = nil,
            successThreshold: Double? = nil,
            timeoutSeconds: Double? = nil
        ) {
            self.httpGet = httpGet
            self.failureThreshold = failureThreshold
            self.initialDelaySeconds = initialDelaySeconds
            self.periodSeconds = periodSeconds
            self.successThreshold = successThreshold
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var requests: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Resources.Requests

        public init(requests: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Resources.Requests) {
            self.requests = requests
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items.Architecture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "amd64": .amd64
            case "arm64": .arm64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .amd64: "amd64"
        case .arm64: "arm64"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items {
    public enum Architecture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case amd64
        case arm64
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Process: Hashable, Sendable, JSON.Coded {
        public var restarts: Double
        @Named("crashLooping")
        public var crashLooping: Bool
        @Named("lastExitCode")
        public var lastExitCode: Double?

        public init(restarts: Double, crashLooping: Bool, lastExitCode: Double? = nil) {
            self.restarts = restarts
            self.crashLooping = crashLooping
            self.lastExitCode = lastExitCode
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var region: String
        @Named("startedAt")
        public var startedAt: String
        public var alive: Bool?
        public var architecture: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items.Architecture?
        public var image: String?
        @Named("lastCheckedAt")
        public var lastCheckedAt: String?
        @Named("memoryMiB")
        public var memoryMiB: Double?
        public var process: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items.Process?
        @Named("stoppedAt")
        public var stoppedAt: String?

        public init(
            id: String,
            region: String,
            startedAt: String,
            alive: Bool? = nil,
            architecture: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items.Architecture? = nil,
            image: String? = nil,
            lastCheckedAt: String? = nil,
            memoryMiB: Double? = nil,
            process: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items.Process? = nil,
            stoppedAt: String? = nil
        ) {
            self.id = id
            self.region = region
            self.startedAt = startedAt
            self.alive = alive
            self.architecture = architecture
            self.image = image
            self.lastCheckedAt = lastCheckedAt
            self.memoryMiB = memoryMiB
            self.process = process
            self.stoppedAt = stoppedAt
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.Value {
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

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case target
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case preview
        case production
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Branch.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Branch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case branch
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.CustomEnvironment.TypeValue {
    public var description: String { rawValue }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.CustomEnvironment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customEnvironment
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("target") { return .target(try VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("branch") { return .branch(try VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Branch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("customEnvironment") {
                    return .customEnvironment(try VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.CustomEnvironment.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .target(let value): try VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.coder.json(value)
                case .branch(let value): try VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Branch.coder.json(value)
                case .customEnvironment(let value): try VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.CustomEnvironment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Target: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.TypeValue
        public var value: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.Value

        public init(value: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.Value) {
            self.value = value
            self.type = .target
        }

        private init(type: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.TypeValue, value: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target.Value) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Branch: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Branch.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .branch
        }

        private init(type: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Branch.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomEnvironment: Hashable, Sendable, JSON.Coded {
        public let type: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.CustomEnvironment.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .customEnvironment
        }

        private init(type: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.CustomEnvironment.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crash_looping": .crashLooping
            case "ready": .ready
            case "reconciling": .reconciling
            case "stopped": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crashLooping: "crash_looping"
        case .ready: "ready"
        case .reconciling: "reconciling"
        case .stopped: "stopped"
        case .other(let value): value
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var image: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Image
        public var instances: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Instances
        public var resources: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Resources
        public var architecture: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Architecture?
        public var command: [String]?
        @Named("configuredInstances")
        public var configuredInstances: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.ConfiguredInstances?
        @Named("livenessProbe")
        public var livenessProbe: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe?
        public var perimeter: String?
        @Named("terminationGracePeriodSeconds")
        public var terminationGracePeriodSeconds: Double?

        public init(
            image: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Image,
            instances: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Instances,
            resources: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Resources,
            architecture: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.Architecture? = nil,
            command: [String]? = nil,
            configuredInstances: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.ConfiguredInstances? = nil,
            livenessProbe: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config.LivenessProbe? = nil,
            perimeter: String? = nil,
            terminationGracePeriodSeconds: Double? = nil
        ) {
            self.image = image
            self.instances = instances
            self.resources = resources
            self.architecture = architecture
            self.command = command
            self.configuredInstances = configuredInstances
            self.livenessProbe = livenessProbe
            self.perimeter = perimeter
            self.terminationGracePeriodSeconds = terminationGracePeriodSeconds
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Instances: Hashable, Sendable, JSON.Coded {
        public var desired: Double
        public var items: [VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items]
        public var ready: Double
        public var total: Double

        public init(desired: Double, items: [VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances.Items], ready: Double, total: Double) {
            self.desired = desired
            self.items = items
            self.ready = ready
            self.total = total
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons {
    public enum Scope: Hashable, Sendable, JSON.Coded {
        indirect case target(VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Target)
        indirect case branch(VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.Branch)
        indirect case customEnvironment(VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope.CustomEnvironment)
        case other(JSON)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crashLooping
        case ready
        case reconciling
        case stopped
        case other(String)
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Daemons: Hashable, Sendable, JSON.Coded {
        public var config: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config
        @Named("createdAt")
        public var createdAt: String
        public var instances: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances
        public var name: String
        public var scope: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope
        public var status: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Status
        @Named("updatedAt")
        public var updatedAt: String
        @Named("deploymentId")
        public var deploymentId: String?

        public init(
            config: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Config,
            createdAt: String,
            instances: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Instances,
            name: String,
            scope: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Scope,
            status: VercelContracts1.V1.Projects.Daemons.Reply.List.Daemons.Status,
            updatedAt: String,
            deploymentId: String? = nil
        ) {
            self.config = config
            self.createdAt = createdAt
            self.instances = instances
            self.name = name
            self.scope = scope
            self.status = status
            self.updatedAt = updatedAt
            self.deploymentId = deploymentId
        }
    }
}

extension VercelContracts1.V1.Projects.Daemons.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var count: Double
        public var next: String?

        public init(count: Double, next: String? = nil) {
            self.count = count
            self.next = next
        }
    }
}
