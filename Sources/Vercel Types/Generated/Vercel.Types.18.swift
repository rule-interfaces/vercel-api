import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_2
public import Vercel_Types_3
public import Vercel_Types_4

extension Vercel {
    public enum Services: Hashable, Sendable, JSON.Coded {
        indirect case experimentalServices(Vercel.Services.ExperimentalServices)
        indirect case experimentalServicesV2(Vercel.Services.ExperimentalServicesV2)
        case other(JSON)
    }
}

extension Vercel.Services.ExperimentalServices.Env.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Services.ExperimentalServices.Env {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceRef = "service-ref"
    }
}

extension Vercel.Services.ExperimentalServices.RoutePrefixSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "generated": .generated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configured: "configured"
        case .generated: "generated"
        case .other(let value): value
        }
    }
}

extension Vercel.Services.ExperimentalServices.Schedule {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Services.ExperimentalServices.Schema {
    public var description: String { rawValue }
}

extension Vercel.Services.ExperimentalServices.Topics {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .objectList(try JSON.Array(Vercel.Services.ExperimentalServices.Topics.ObjectList.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .objectList(let value): try JSON.Array(Vercel.Services.ExperimentalServices.Topics.ObjectList.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Services.ExperimentalServices.Topics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectList: Hashable, Sendable, JSON.Coded {
        public var topic: String
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Double?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Double?

        public init(topic: String, initialDelaySeconds: Double? = nil, retryAfterSeconds: Double? = nil) {
            self.topic = topic
            self.initialDelaySeconds = initialDelaySeconds
            self.retryAfterSeconds = retryAfterSeconds
        }
    }
}

extension Vercel.Services.ExperimentalServices.Trigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queue": .queue
            case "schedule": .schedule
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queue: "queue"
        case .schedule: "schedule"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension Vercel.Services.ExperimentalServices.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cron": .cron
            case "job": .job
            case "web": .web
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cron: "cron"
        case .job: "job"
        case .web: "web"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Vercel.Services.ExperimentalServices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Env: Hashable, Sendable, JSON.Coded {
        public var service: String
        public let type: Vercel.Services.ExperimentalServices.Env.TypeValue

        public init(service: String) {
            self.service = service
            self.type = .serviceRef
        }

        private init(service: String, type: Vercel.Services.ExperimentalServices.Env.TypeValue) {
            self.service = service
            self.type = type
        }
    }
}

extension Vercel.Services.ExperimentalServices {
    public enum RoutePrefixSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case generated
        case other(String)
    }
}

extension Vercel.Services.ExperimentalServices {
    public enum Schedule: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.Services.ExperimentalServices {
    public enum Schema: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentalServices
    }
}

extension Vercel.Services.ExperimentalServices {
    public enum Topics: Hashable, Sendable, JSON.Coded {
        indirect case textList([String])
        indirect case objectList([Vercel.Services.ExperimentalServices.Topics.ObjectList])
        case other(JSON)
    }
}

extension Vercel.Services.ExperimentalServices {
    public enum Trigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queue
        case schedule
        case workflow
        case other(String)
    }
}

extension Vercel.Services.ExperimentalServices {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cron
        case job
        case web
        case worker
        case other(String)
    }
}

extension Vercel.Services.ExperimentalServicesV2.Headers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeadersValue: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2.Proxy.Matcher {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Services.ExperimentalServicesV2.Proxy {
    public enum Matcher: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms.Op {
    public var description: String { rawValue }
}

extension Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms.TypeValue {
    public var description: String { rawValue }
}

extension Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms {
    public enum Op: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case set
    }
}

extension Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requestPath = "request.path"
    }
}

extension Vercel.Services.ExperimentalServicesV2.Rewrites {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transforms: Hashable, Sendable, JSON.Coded {
        public var args: String
        public let op: Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms.Op
        public let type: Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms.TypeValue
        public var env: [String]?
        public var fallback: Bool?

        public init(args: String, env: [String]? = nil, fallback: Bool? = nil) {
            self.args = args
            self.env = env
            self.fallback = fallback
            self.op = .set
            self.type = .requestPath
        }

        private init(
            args: String,
            op: Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms.Op,
            type: Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms.TypeValue,
            env: [String]?,
            fallback: Bool?
        ) {
            self.args = args
            self.op = op
            self.type = type
            self.env = env
            self.fallback = fallback
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2.Routes.Handle.HandleValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "filesystem": .filesystem
            case "hit": .hit
            case "miss": .miss
            case "resource": .resource
            case "rewrite": .rewrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .filesystem: "filesystem"
        case .hit: "hit"
        case .miss: "miss"
        case .resource: "resource"
        case .rewrite: "rewrite"
        case .other(let value): value
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2.Routes.Handle {
    public enum HandleValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case filesystem
        case hit
        case miss
        case resource
        case rewrite
        case other(String)
    }
}

extension Vercel.Services.ExperimentalServicesV2.Routes {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["src"]) { return .caseSensitive(try Vercel.Services.ExperimentalServicesV2.Routes.CaseSensitive.coder.parse(json: json)) }
                if json.isObject && Vercel.has(json, ["handle"]) { return .handle(try Vercel.Services.ExperimentalServicesV2.Routes.Handle.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .caseSensitive(let value): try Vercel.Services.ExperimentalServicesV2.Routes.CaseSensitive.coder.json(value)
                case .handle(let value): try Vercel.Services.ExperimentalServicesV2.Routes.Handle.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Services.ExperimentalServicesV2.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseSensitive: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        public var check: Bool?
        public var `continue`: Bool?
        public var dest: String?
        public var destination: Vercel.Destination?
        public var env: [String]?
        public var has: [Vercel.Has]?
        public var headers: [String: String]?
        public var important: Bool?
        public var locale: Vercel.Locale?
        public var methods: [String]?
        public var middleware: Double?
        @Named("middlewarePath")
        public var middlewarePath: String?
        @Named("middlewareRawSrc")
        public var middlewareRawSrc: [String]?
        public var missing: [Vercel.Has]?
        public var mitigate: Vercel.Mitigate?
        public var override: Bool?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        public var source: String?
        public var status: Double?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [Vercel.Transforms]?

        public init(
            src: String,
            caseSensitive: Bool? = nil,
            check: Bool? = nil,
            continue: Bool? = nil,
            dest: String? = nil,
            destination: Vercel.Destination? = nil,
            env: [String]? = nil,
            has: [Vercel.Has]? = nil,
            headers: [String: String]? = nil,
            important: Bool? = nil,
            locale: Vercel.Locale? = nil,
            methods: [String]? = nil,
            middleware: Double? = nil,
            middlewarePath: String? = nil,
            middlewareRawSrc: [String]? = nil,
            missing: [Vercel.Has]? = nil,
            mitigate: Vercel.Mitigate? = nil,
            override: Bool? = nil,
            respectOriginCacheControl: Bool? = nil,
            source: String? = nil,
            status: Double? = nil,
            statusCode: Double? = nil,
            transforms: [Vercel.Transforms]? = nil
        ) {
            self.src = src
            self.caseSensitive = caseSensitive
            self.check = check
            self.`continue` = `continue`
            self.dest = dest
            self.destination = destination
            self.env = env
            self.has = has
            self.headers = headers
            self.important = important
            self.locale = locale
            self.methods = methods
            self.middleware = middleware
            self.middlewarePath = middlewarePath
            self.middlewareRawSrc = middlewareRawSrc
            self.missing = missing
            self.mitigate = mitigate
            self.override = override
            self.respectOriginCacheControl = respectOriginCacheControl
            self.source = source
            self.status = status
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Handle: Hashable, Sendable, JSON.Coded {
        public var handle: Vercel.Services.ExperimentalServicesV2.Routes.Handle.HandleValue
        public var dest: String?
        public var src: String?
        public var status: Double?

        public init(handle: Vercel.Services.ExperimentalServicesV2.Routes.Handle.HandleValue, dest: String? = nil, src: String? = nil, status: Double? = nil) {
            self.handle = handle
            self.dest = dest
            self.src = src
            self.status = status
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2.Schema {
    public var description: String { rawValue }
}

extension Vercel.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var headers: [Vercel.Services.ExperimentalServicesV2.Headers.HeadersValue]
        public var source: String
        public var has: [Vercel.Has]?
        public var missing: [Vercel.Has]?

        public init(headers: [Vercel.Services.ExperimentalServicesV2.Headers.HeadersValue], source: String, has: [Vercel.Has]? = nil, missing: [Vercel.Has]? = nil) {
            self.headers = headers
            self.source = source
            self.has = has
            self.missing = missing
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proxy: Hashable, Sendable, JSON.Coded {
        public var entrypoint: String
        public var matcher: Vercel.Services.ExperimentalServicesV2.Proxy.Matcher?

        public init(entrypoint: String, matcher: Vercel.Services.ExperimentalServicesV2.Proxy.Matcher? = nil) {
            self.entrypoint = entrypoint
            self.matcher = matcher
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Redirects: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var source: String
        public var env: [String]?
        public var has: [Vercel.Has]?
        public var missing: [Vercel.Has]?
        public var permanent: Bool?
        @Named("statusCode")
        public var statusCode: Double?

        public init(destination: String, source: String, env: [String]? = nil, has: [Vercel.Has]? = nil, missing: [Vercel.Has]? = nil, permanent: Bool? = nil, statusCode: Double? = nil) {
            self.destination = destination
            self.source = source
            self.env = env
            self.has = has
            self.missing = missing
            self.permanent = permanent
            self.statusCode = statusCode
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rewrites: Hashable, Sendable, JSON.Coded {
        public var destination: Vercel.Destination
        public var source: String
        public var env: [String]?
        public var has: [Vercel.Has]?
        public var missing: [Vercel.Has]?
        @Named("respectOriginCacheControl")
        public var respectOriginCacheControl: Bool?
        @Named("statusCode")
        public var statusCode: Double?
        public var transforms: [Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms]?

        public init(
            destination: Vercel.Destination,
            source: String,
            env: [String]? = nil,
            has: [Vercel.Has]? = nil,
            missing: [Vercel.Has]? = nil,
            respectOriginCacheControl: Bool? = nil,
            statusCode: Double? = nil,
            transforms: [Vercel.Services.ExperimentalServicesV2.Rewrites.Transforms]? = nil
        ) {
            self.destination = destination
            self.source = source
            self.env = env
            self.has = has
            self.missing = missing
            self.respectOriginCacheControl = respectOriginCacheControl
            self.statusCode = statusCode
            self.transforms = transforms
        }
    }
}

extension Vercel.Services.ExperimentalServicesV2 {
    public enum Routes: Hashable, Sendable, JSON.Coded {
        indirect case caseSensitive(Vercel.Services.ExperimentalServicesV2.Routes.CaseSensitive)
        indirect case handle(Vercel.Services.ExperimentalServicesV2.Routes.Handle)
        case other(JSON)
    }
}

extension Vercel.Services.ExperimentalServicesV2 {
    public enum Schema: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentalServicesV2
    }
}

extension Vercel.Services {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["schema"] == .string("experimentalServices") { return .experimentalServices(try Vercel.Services.ExperimentalServices.coder.parse(json: json)) }
                if json.isObject && json["schema"] == .string("experimentalServicesV2") { return .experimentalServicesV2(try Vercel.Services.ExperimentalServicesV2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentalServices(let value): try Vercel.Services.ExperimentalServices.coder.json(value)
                case .experimentalServicesV2(let value): try Vercel.Services.ExperimentalServicesV2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Vercel.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalServices: Hashable, Sendable, JSON.Coded {
        public var builder: Vercel.Builder
        public var name: String
        public let schema: Vercel.Services.ExperimentalServices.Schema
        public var type: Vercel.Services.ExperimentalServices.TypeValue
        public var workspace: String
        @Named("buildCommand")
        public var buildCommand: String?
        public var entrypoint: String?
        public var env: [String: Vercel.Services.ExperimentalServices.Env]?
        public var framework: String?
        public var group: String?
        @Named("handlerFunction")
        public var handlerFunction: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("preDeployCommand")
        public var preDeployCommand: String?
        @Named("routePrefix")
        public var routePrefix: String?
        @Named("routePrefixSource")
        public var routePrefixSource: Vercel.Services.ExperimentalServices.RoutePrefixSource?
        public var runtime: String?
        public var schedule: Vercel.Services.ExperimentalServices.Schedule?
        public var subdomain: String?
        public var topics: Vercel.Services.ExperimentalServices.Topics?
        public var trigger: Vercel.Services.ExperimentalServices.Trigger?

        @inline(never)
        public init(
            builder: Vercel.Builder,
            name: String,
            type: Vercel.Services.ExperimentalServices.TypeValue,
            workspace: String,
            buildCommand: String? = nil,
            entrypoint: String? = nil,
            env: [String: Vercel.Services.ExperimentalServices.Env]? = nil,
            framework: String? = nil,
            group: String? = nil,
            handlerFunction: String? = nil,
            installCommand: String? = nil,
            preDeployCommand: String? = nil,
            routePrefix: String? = nil,
            routePrefixSource: Vercel.Services.ExperimentalServices.RoutePrefixSource? = nil,
            runtime: String? = nil,
            schedule: Vercel.Services.ExperimentalServices.Schedule? = nil,
            subdomain: String? = nil,
            topics: Vercel.Services.ExperimentalServices.Topics? = nil,
            trigger: Vercel.Services.ExperimentalServices.Trigger? = nil
        ) {
            self.builder = builder
            self.name = name
            self.type = type
            self.workspace = workspace
            self.buildCommand = buildCommand
            self.entrypoint = entrypoint
            self.env = env
            self.framework = framework
            self.group = group
            self.handlerFunction = handlerFunction
            self.installCommand = installCommand
            self.preDeployCommand = preDeployCommand
            self.routePrefix = routePrefix
            self.routePrefixSource = routePrefixSource
            self.runtime = runtime
            self.schedule = schedule
            self.subdomain = subdomain
            self.topics = topics
            self.trigger = trigger
            self.schema = .experimentalServices
        }

        private init(
            builder: Vercel.Builder,
            name: String,
            schema: Vercel.Services.ExperimentalServices.Schema,
            type: Vercel.Services.ExperimentalServices.TypeValue,
            workspace: String,
            buildCommand: String?,
            entrypoint: String?,
            env: [String: Vercel.Services.ExperimentalServices.Env]?,
            framework: String?,
            group: String?,
            handlerFunction: String?,
            installCommand: String?,
            preDeployCommand: String?,
            routePrefix: String?,
            routePrefixSource: Vercel.Services.ExperimentalServices.RoutePrefixSource?,
            runtime: String?,
            schedule: Vercel.Services.ExperimentalServices.Schedule?,
            subdomain: String?,
            topics: Vercel.Services.ExperimentalServices.Topics?,
            trigger: Vercel.Services.ExperimentalServices.Trigger?
        ) {
            self.builder = builder
            self.name = name
            self.schema = schema
            self.type = type
            self.workspace = workspace
            self.buildCommand = buildCommand
            self.entrypoint = entrypoint
            self.env = env
            self.framework = framework
            self.group = group
            self.handlerFunction = handlerFunction
            self.installCommand = installCommand
            self.preDeployCommand = preDeployCommand
            self.routePrefix = routePrefix
            self.routePrefixSource = routePrefixSource
            self.runtime = runtime
            self.schedule = schedule
            self.subdomain = subdomain
            self.topics = topics
            self.trigger = trigger
        }
    }
}

extension Vercel.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentalServicesV2: Hashable, Sendable, JSON.Coded {
        public var builder: Vercel.Builder
        public var name: String
        public var root: String
        public let schema: Vercel.Services.ExperimentalServicesV2.Schema
        public var bindings: [Vercel.Bindings]?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("cleanUrls")
        public var cleanUrls: Bool?
        public var command: [String]?
        @Named("devCommand")
        public var devCommand: String?
        public var entrypoint: String?
        public var framework: String?
        public var functions: [String: Vercel.Functions]?
        public var headers: [Vercel.Services.ExperimentalServicesV2.Headers]?
        @Named("ignoreCommand")
        public var ignoreCommand: String?
        public var image: String?
        @Named("installCommand")
        public var installCommand: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        public var proxy: Vercel.Services.ExperimentalServicesV2.Proxy?
        public var redirects: [Vercel.Services.ExperimentalServicesV2.Redirects]?
        public var rewrites: [Vercel.Services.ExperimentalServicesV2.Rewrites]?
        public var routes: [Vercel.Services.ExperimentalServicesV2.Routes]?
        public var runtime: String?
        @Named("trailingSlash")
        public var trailingSlash: Bool?

        @inline(never)
        public init(
            builder: Vercel.Builder,
            name: String,
            root: String,
            bindings: [Vercel.Bindings]? = nil,
            buildCommand: String? = nil,
            cleanUrls: Bool? = nil,
            command: [String]? = nil,
            devCommand: String? = nil,
            entrypoint: String? = nil,
            framework: String? = nil,
            functions: [String: Vercel.Functions]? = nil,
            headers: [Vercel.Services.ExperimentalServicesV2.Headers]? = nil,
            ignoreCommand: String? = nil,
            image: String? = nil,
            installCommand: String? = nil,
            outputDirectory: String? = nil,
            proxy: Vercel.Services.ExperimentalServicesV2.Proxy? = nil,
            redirects: [Vercel.Services.ExperimentalServicesV2.Redirects]? = nil,
            rewrites: [Vercel.Services.ExperimentalServicesV2.Rewrites]? = nil,
            routes: [Vercel.Services.ExperimentalServicesV2.Routes]? = nil,
            runtime: String? = nil,
            trailingSlash: Bool? = nil
        ) {
            self.builder = builder
            self.name = name
            self.root = root
            self.bindings = bindings
            self.buildCommand = buildCommand
            self.cleanUrls = cleanUrls
            self.command = command
            self.devCommand = devCommand
            self.entrypoint = entrypoint
            self.framework = framework
            self.functions = functions
            self.headers = headers
            self.ignoreCommand = ignoreCommand
            self.image = image
            self.installCommand = installCommand
            self.outputDirectory = outputDirectory
            self.proxy = proxy
            self.redirects = redirects
            self.rewrites = rewrites
            self.routes = routes
            self.runtime = runtime
            self.trailingSlash = trailingSlash
            self.schema = .experimentalServicesV2
        }

        private init(
            builder: Vercel.Builder,
            name: String,
            root: String,
            schema: Vercel.Services.ExperimentalServicesV2.Schema,
            bindings: [Vercel.Bindings]?,
            buildCommand: String?,
            cleanUrls: Bool?,
            command: [String]?,
            devCommand: String?,
            entrypoint: String?,
            framework: String?,
            functions: [String: Vercel.Functions]?,
            headers: [Vercel.Services.ExperimentalServicesV2.Headers]?,
            ignoreCommand: String?,
            image: String?,
            installCommand: String?,
            outputDirectory: String?,
            proxy: Vercel.Services.ExperimentalServicesV2.Proxy?,
            redirects: [Vercel.Services.ExperimentalServicesV2.Redirects]?,
            rewrites: [Vercel.Services.ExperimentalServicesV2.Rewrites]?,
            routes: [Vercel.Services.ExperimentalServicesV2.Routes]?,
            runtime: String?,
            trailingSlash: Bool?
        ) {
            self.builder = builder
            self.name = name
            self.root = root
            self.schema = schema
            self.bindings = bindings
            self.buildCommand = buildCommand
            self.cleanUrls = cleanUrls
            self.command = command
            self.devCommand = devCommand
            self.entrypoint = entrypoint
            self.framework = framework
            self.functions = functions
            self.headers = headers
            self.ignoreCommand = ignoreCommand
            self.image = image
            self.installCommand = installCommand
            self.outputDirectory = outputDirectory
            self.proxy = proxy
            self.redirects = redirects
            self.rewrites = rewrites
            self.routes = routes
            self.runtime = runtime
            self.trailingSlash = trailingSlash
        }
    }
}
