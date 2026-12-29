import Coder_Macros
public import JSON
public import JSON_Macros
public import Vercel_Types_1
public import Vercel_Types_3

extension Vercel {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Builder: Hashable, Sendable, JSON.Coded {
        public var use: String
        public var config: Vercel.Builder.Config?
        public var src: String?

        @inline(never)
        public init(use: String, config: Vercel.Builder.Config? = nil, src: String? = nil) {
            self.use = use
            self.config = config
            self.src = src
        }
    }
}

extension Vercel.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme {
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

extension Vercel.Builder.Config.Daemon.LivenessProbe.HttpGet {
    public enum Scheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case other(String)
    }
}

extension Vercel.Builder.Config.Daemon.LivenessProbe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpGet: Hashable, Sendable, JSON.Coded {
        public var port: Double
        public var host: String?
        @Named("httpHeaders")
        public var httpHeaders: [Vercel.HttpHeaders]?
        public var path: String?
        public var scheme: Vercel.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme?

        public init(port: Double, host: String? = nil, httpHeaders: [Vercel.HttpHeaders]? = nil, path: String? = nil, scheme: Vercel.Builder.Config.Daemon.LivenessProbe.HttpGet.Scheme? = nil) {
            self.port = port
            self.host = host
            self.httpHeaders = httpHeaders
            self.path = path
            self.scheme = scheme
        }
    }
}

extension Vercel.Builder.Config.Daemon.Resources.Requests.Memory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1Gi": ._1Gi
            case "2Gi": ._2Gi
            case "4Gi": ._4Gi
            case "8Gi": ._8Gi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Gi: "1Gi"
        case ._2Gi: "2Gi"
        case ._4Gi: "4Gi"
        case ._8Gi: "8Gi"
        case .other(let value): value
        }
    }
}

extension Vercel.Builder.Config.Daemon.Resources.Requests {
    public enum Memory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Gi
        case _2Gi
        case _4Gi
        case _8Gi
        case other(String)
    }
}

extension Vercel.Builder.Config.Daemon.Resources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Requests: Hashable, Sendable, JSON.Coded {
        public var memory: Vercel.Builder.Config.Daemon.Resources.Requests.Memory

        public init(memory: Vercel.Builder.Config.Daemon.Resources.Requests.Memory) {
            self.memory = memory
        }
    }
}

extension Vercel.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LivenessProbe: Hashable, Sendable, JSON.Coded {
        @Named("httpGet")
        public var httpGet: Vercel.Builder.Config.Daemon.LivenessProbe.HttpGet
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
            httpGet: Vercel.Builder.Config.Daemon.LivenessProbe.HttpGet,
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

extension Vercel.Builder.Config.Daemon {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resources: Hashable, Sendable, JSON.Coded {
        public var requests: Vercel.Builder.Config.Daemon.Resources.Requests

        public init(requests: Vercel.Builder.Config.Daemon.Resources.Requests) {
            self.requests = requests
        }
    }
}

extension Vercel.Builder.Config.ExcludeFiles {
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

extension Vercel.Builder.Config.IncludeFiles {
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

extension Vercel.Builder.Config.MiddlewareMatcher {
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

extension Vercel.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Daemon: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var bindings: [Vercel.Bindings]?
        public var command: [String]?
        public var entrypoint: String?
        public var image: String?
        public var instances: [String: Double]?
        @Named("livenessProbe")
        public var livenessProbe: Vercel.Builder.Config.Daemon.LivenessProbe?
        public var perimeter: String?
        public var replicas: [String: Double]?
        public var resources: Vercel.Builder.Config.Daemon.Resources?
        public var root: String?
        @Named("terminationGracePeriodSeconds")
        public var terminationGracePeriodSeconds: Double?
        @Named("buildTarget")
        public var buildTarget: String?

        public init(
            name: String,
            bindings: [Vercel.Bindings]? = nil,
            command: [String]? = nil,
            entrypoint: String? = nil,
            image: String? = nil,
            instances: [String: Double]? = nil,
            livenessProbe: Vercel.Builder.Config.Daemon.LivenessProbe? = nil,
            perimeter: String? = nil,
            replicas: [String: Double]? = nil,
            resources: Vercel.Builder.Config.Daemon.Resources? = nil,
            root: String? = nil,
            terminationGracePeriodSeconds: Double? = nil,
            buildTarget: String? = nil
        ) {
            self.name = name
            self.bindings = bindings
            self.command = command
            self.entrypoint = entrypoint
            self.image = image
            self.instances = instances
            self.livenessProbe = livenessProbe
            self.perimeter = perimeter
            self.replicas = replicas
            self.resources = resources
            self.root = root
            self.terminationGracePeriodSeconds = terminationGracePeriodSeconds
            self.buildTarget = buildTarget
        }
    }
}

extension Vercel.Builder.Config {
    public enum ExcludeFiles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.Builder.Config {
    public enum IncludeFiles: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.Builder.Config {
    public enum MiddlewareMatcher: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension Vercel.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectSettings: Hashable, Sendable, JSON.Coded {
        @Named("autoExposeSystemEnvs")
        public var autoExposeSystemEnvs: Bool?
        @Named("buildCommand")
        public var buildCommand: String?
        @Named("commandForIgnoringBuildStep")
        public var commandForIgnoringBuildStep: String?
        @Named("createdAt")
        public var createdAt: Double?
        @Named("devCommand")
        public var devCommand: String?
        @Named("directoryListing")
        public var directoryListing: Bool?
        public var framework: String?
        @Named("gitForkProtection")
        public var gitForkProtection: Bool?
        @Named("installCommand")
        public var installCommand: String?
        @Named("monorepoManager")
        public var monorepoManager: String?
        @Named("nodeVersion")
        public var nodeVersion: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("rootDirectory")
        public var rootDirectory: String?
        @Named("sourceFilesOutsideRootDirectory")
        public var sourceFilesOutsideRootDirectory: Bool?
        @Named("vercelFlags")
        public var vercelFlags: Vercel.VercelFlags?

        public init(
            autoExposeSystemEnvs: Bool? = nil,
            buildCommand: String? = nil,
            commandForIgnoringBuildStep: String? = nil,
            createdAt: Double? = nil,
            devCommand: String? = nil,
            directoryListing: Bool? = nil,
            framework: String? = nil,
            gitForkProtection: Bool? = nil,
            installCommand: String? = nil,
            monorepoManager: String? = nil,
            nodeVersion: String? = nil,
            outputDirectory: String? = nil,
            rootDirectory: String? = nil,
            sourceFilesOutsideRootDirectory: Bool? = nil,
            vercelFlags: Vercel.VercelFlags? = nil
        ) {
            self.autoExposeSystemEnvs = autoExposeSystemEnvs
            self.buildCommand = buildCommand
            self.commandForIgnoringBuildStep = commandForIgnoringBuildStep
            self.createdAt = createdAt
            self.devCommand = devCommand
            self.directoryListing = directoryListing
            self.framework = framework
            self.gitForkProtection = gitForkProtection
            self.installCommand = installCommand
            self.monorepoManager = monorepoManager
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.rootDirectory = rootDirectory
            self.sourceFilesOutsideRootDirectory = sourceFilesOutsideRootDirectory
            self.vercelFlags = vercelFlags
        }
    }
}

extension Vercel.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulesEntrypoint: Hashable, Sendable, JSON.Coded {
        public var files: [String]

        public init(files: [String]) {
            self.files = files
        }
    }
}

extension Vercel.Builder.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulesModule: Hashable, Sendable, JSON.Coded {
        public var module: String

        public init(module: String) {
            self.module = module
        }
    }
}

extension Vercel.Builder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("buildCommand")
        public var buildCommand: String?
        public var buildpack: String?
        public var bundle: Bool?
        @Named("bunVersion")
        public var bunVersion: String?
        public var daemon: Vercel.Builder.Config.Daemon?
        public var debug: Bool?
        @Named("devCommand")
        public var devCommand: String?
        @Named("excludeFiles")
        public var excludeFiles: Vercel.Builder.Config.ExcludeFiles?
        public var framework: String?
        public var functions: [String: Vercel.Functions]?
        public var helpers: Bool?
        public var `import`: [String: String]?
        @Named("includeFiles")
        public var includeFiles: Vercel.Builder.Config.IncludeFiles?
        @Named("installCommand")
        public var installCommand: String?
        public var ldsflags: String?
        @Named("maxLambdaSize")
        public var maxLambdaSize: String?
        public var middleware: Bool?
        @Named("middlewareMatcher")
        public var middlewareMatcher: Vercel.Builder.Config.MiddlewareMatcher?
        @Named("middlewareRuntime")
        public var middlewareRuntime: String?
        @Named("nodeVersion")
        public var nodeVersion: String?
        @Named("outputDirectory")
        public var outputDirectory: String?
        @Named("projectSettings")
        public var projectSettings: Vercel.Builder.Config.ProjectSettings?
        @Named("publishContainerImages")
        public var publishContainerImages: Bool?
        public var rust: String?
        @Named("schedulesEntrypoint")
        public var schedulesEntrypoint: Vercel.Builder.Config.SchedulesEntrypoint?
        @Named("schedulesModule")
        public var schedulesModule: Vercel.Builder.Config.SchedulesModule?
        @Named("serviceName")
        public var serviceName: String?
        @Named("zeroConfig")
        public var zeroConfig: Bool?

        @inline(never)
        public init(
            buildCommand: String? = nil,
            buildpack: String? = nil,
            bundle: Bool? = nil,
            bunVersion: String? = nil,
            daemon: Vercel.Builder.Config.Daemon? = nil,
            debug: Bool? = nil,
            devCommand: String? = nil,
            excludeFiles: Vercel.Builder.Config.ExcludeFiles? = nil,
            framework: String? = nil,
            functions: [String: Vercel.Functions]? = nil,
            helpers: Bool? = nil,
            import: [String: String]? = nil,
            includeFiles: Vercel.Builder.Config.IncludeFiles? = nil,
            installCommand: String? = nil,
            ldsflags: String? = nil,
            maxLambdaSize: String? = nil,
            middleware: Bool? = nil,
            middlewareMatcher: Vercel.Builder.Config.MiddlewareMatcher? = nil,
            middlewareRuntime: String? = nil,
            nodeVersion: String? = nil,
            outputDirectory: String? = nil,
            projectSettings: Vercel.Builder.Config.ProjectSettings? = nil,
            publishContainerImages: Bool? = nil,
            rust: String? = nil,
            schedulesEntrypoint: Vercel.Builder.Config.SchedulesEntrypoint? = nil,
            schedulesModule: Vercel.Builder.Config.SchedulesModule? = nil,
            serviceName: String? = nil,
            zeroConfig: Bool? = nil
        ) {
            self.buildCommand = buildCommand
            self.buildpack = buildpack
            self.bundle = bundle
            self.bunVersion = bunVersion
            self.daemon = daemon
            self.debug = debug
            self.devCommand = devCommand
            self.excludeFiles = excludeFiles
            self.framework = framework
            self.functions = functions
            self.helpers = helpers
            self.`import` = `import`
            self.includeFiles = includeFiles
            self.installCommand = installCommand
            self.ldsflags = ldsflags
            self.maxLambdaSize = maxLambdaSize
            self.middleware = middleware
            self.middlewareMatcher = middlewareMatcher
            self.middlewareRuntime = middlewareRuntime
            self.nodeVersion = nodeVersion
            self.outputDirectory = outputDirectory
            self.projectSettings = projectSettings
            self.publishContainerImages = publishContainerImages
            self.rust = rust
            self.schedulesEntrypoint = schedulesEntrypoint
            self.schedulesModule = schedulesModule
            self.serviceName = serviceName
            self.zeroConfig = zeroConfig
        }
    }
}
