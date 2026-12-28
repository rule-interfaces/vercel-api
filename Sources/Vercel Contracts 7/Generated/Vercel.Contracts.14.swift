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

extension VercelContracts7.V1.Microfrontends.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProductionMfeConfig: ProductionMfeConfig.Interface, Sendable {
        public protocol Interface {
            func get(
                projectIdOrName: String,
                _ query: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Request.GetQuery
            ) async throws(Vercel.Failure) -> VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig: HTTP.Interface {}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/microfrontends/projects"
        \.projectIdOrName
        "production-mfe-config"
        HTTP.Query.form(VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Request.GetQuery.self)
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig {
    public enum Request {}
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Request {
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

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig {
    public enum Reply {}
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply {
    @Coded(keys: .snake)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var config: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config?

        public init(config: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config? = nil) {
            self.config = config
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.Development.Local {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.Development {
    public enum Local: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Development: Hashable, Sendable, JSON.Coded {
        public var fallback: String
        public var local: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.Development.Local?
        public var task: String?

        public init(fallback: String, local: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.Development.Local? = nil, task: String? = nil) {
            self.fallback = fallback
            self.local = local
            self.task = task
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.Development.Local {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.Development {
    public enum Local: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Development: Hashable, Sendable, JSON.Coded {
        public var fallback: String?
        public var local: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.Development.Local?
        public var task: String?

        public init(
            fallback: String? = nil,
            local: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.Development.Local? = nil,
            task: String? = nil
        ) {
            self.fallback = fallback
            self.local = local
            self.task = task
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoutingValue: Hashable, Sendable, JSON.Coded {
        public var paths: [String]
        public var flag: String?
        public var group: String?

        public init(paths: [String], flag: String? = nil, group: String? = nil) {
            self.paths = paths
            self.flag = flag
            self.group = group
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications {
    public static var coder: Vercel.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Vercel.has(json, ["development", "projectId"]) {
                    return .object(try VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.coder.parse(json: json))
                }
                if json.isObject && Vercel.has(json, ["projectId", "routing"]) {
                    return .routing(try VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.coder.json(value)
                case .routing(let value): try VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var development: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.Development
        @Named("projectId")
        public var projectId: String
        @Named("packageName")
        public var packageName: String?

        public init(development: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object.Development, projectId: String, packageName: String? = nil) {
            self.development = development
            self.projectId = projectId
            self.packageName = packageName
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routing: Hashable, Sendable, JSON.Coded {
        public var routing: [VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.RoutingValue]
        @Named("projectId")
        public var projectId: String
        @Named("assetPrefix")
        public var assetPrefix: String?
        public var development: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.Development?
        @Named("packageName")
        public var packageName: String?

        public init(
            routing: [VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.RoutingValue],
            projectId: String,
            assetPrefix: String? = nil,
            development: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing.Development? = nil,
            packageName: String? = nil
        ) {
            self.routing = routing
            self.projectId = projectId
            self.assetPrefix = assetPrefix
            self.development = development
            self.packageName = packageName
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config {
    public enum Applications: Hashable, Sendable, JSON.Coded {
        indirect case object(VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Object)
        indirect case routing(VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications.Routing)
        case other(JSON)
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Options: Hashable, Sendable, JSON.Coded {
        @Named("disableOverrides")
        public var disableOverrides: Bool?
        @Named("localProxyPort")
        public var localProxyPort: Double?

        public init(disableOverrides: Bool? = nil, localProxyPort: Double? = nil) {
            self.disableOverrides = disableOverrides
            self.localProxyPort = localProxyPort
        }
    }
}

extension VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var applications: [String: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications]
        @Named("$schema")
        public var schema: String?
        public var options: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Options?
        public var version: String?

        public init(
            applications: [String: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Applications],
            schema: String? = nil,
            options: VercelContracts7.V1.Microfrontends.Projects.ProductionMfeConfig.Reply.Get.Config.Options? = nil,
            version: String? = nil
        ) {
            self.applications = applications
            self.schema = schema
            self.options = options
            self.version = version
        }
    }
}
